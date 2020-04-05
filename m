From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tomcat: rewrite module
Date: Sun, 05 Apr 2020 18:39:58 +0000
Message-ID: <84377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current `tomcat` module suffers from a few shortcomings, such as
- it [doesn't expose configuration of server-wide components such as Engine or Connector](https://github.com/NixOS/nixpkgs/issues/61225)
- state, configuration, logging, and applications are all stored in the same stateful directory which then necessitates less than desirable options like [purifyOnStart](https://github.com/NixOS/nixpkgs/pull/44303)
- the code is extremely difficult to read and reason through properly, especially for those new to `nix` and NixOS
- how to use the module is confusing and [not well understood](https://discourse.nixos.org/t/nixops-and-tomcat/1472), deviating from NixOS norms
- the module would benefit from a section in the manual explaining some basic use cases and how to configure them, [avoiding potential confusion](https://github.com/NixOS/nixpkgs/issues/79963)
- to enable `ssl` the user is encouraged to place a secret (keystore or certificate password) on the nix store

###### Things I'm proposing
A rewrite of the module which lists `tomcat` use cases and then provides solutions to these use cases, addressing the above mentioned shortcomings of the current module.

After identifying some common use cases of `tomcat` that are relevant to me I have taken a very rough (and extremely incomplete) first pass at rewriting the module. Many options `description` values are empty or incorrect (copy+paste from another module), but I wanted to start a conversation with interested parties to see how we might improve `tomcat` on NixOS.

Here is what I came up with:
- local development, ssl doesn't matter, you want to serve over port `8080` as is the default expressed in `server.xml` from upstream
```
# quick and easy, up and running on port 8080, the developer can work from appBase
services.tomcat.enable = true;
services.tomcat.virtualHosts.localhost = {
  appBase = "/var/www/tomcat";
};
```
- run `tomcat` as a full featured web server on ports 80 and 443, PEM certificates provisioned by Let's Encrypt, requiring no keystore password in the nix store
```
# full Let's Encrypt integration out of the box, easy to host multiple sites, sane defaults but power to override most settings through various module options
services.tomcat.enable = true;
services.tomcat.virtualHosts."blog.example.org" = {
  enableACME = true;
  forceSSL = true;
  appBase = localpkgs.my-blog-war-file;
};
services.tomcat.virtualHosts."forum.example.org" = {
  enableACME = true;
  onlySSL = true;
  appBase = "/var/www/forum.example.org";
  sslHostConfig = {
      disableCompression = false;
      disableSessionTickets = true;
      honorCipherOrder = false;
  };
};
```
- serve java content through a web server like `nginx` or `apache-httpd` via `mod_jk` or reverse proxy, where `tomcat` is installed on the same machine as your web server
```
# I'm not so familiar with AJP so I need to research this more
services.tomcat.enable = true;
services.tomcat.connectors = [
  { port = 8080; protocol = "HTTP/1.1"; }
  { port = 9009; protocol="AJP/1.3"; }
];
services.tomcat.virtualHosts.localhost = {
  appBase = "/webapps";
};
# configure your web server to connect to tomcat over the appropriate port, depending on reverse proxy or mod_jk
```
- run several instances of `tomcat` over multiple servers and use something like `apache-httpd` or `nginx` to load balance them, possibly using a self signed certificate
```
# example to follow
```
###### What I want from you

@danbst @pvgoran @deliciouslytyped @tomberek @abathur as potentially interested individuals
Opinions, thoughts, comments, your use cases, module requests, examples, discussion of what I'm proposing is a good path forward or not. Minor review of code so far if you feel like it, keeping in mind it outs **not** complete. I have tested a few workflows, but not all yet.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84377
base-commit: 17812e653d89c46d68b7b10e290b1c16758f4e47
