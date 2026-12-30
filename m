From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/onlyoffice: gixy failures
Date: Wed, 30 Dec 2026 10:33:34 +0000
Message-ID: <609384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609384
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

it seems gixy gained some new validations and the onlyoffice config fails them.

for now you can work around them with `services.nginx.checkConfig.enable = false` but of course we should review them and update the config to remove all doubt.

### Steps to reproduce

enable onlyoffice

### Expected behaviour

it starts in nginx

### Screenshots

_No response_

### Relevant log output

```console
>> Problem: [proxy_pass_normalized] proxy_pass can send an unintended path upstream.
Description: The path `proxy_pass` sends upstream can differ from the one NGINX matched when the location and the `proxy_pass` URI disagree on a trailing slash, when `$uri` or a regex capture is sent decoded and unescaped, or when a raw path from `rewrite ^ $request_uri` is escaped twice.
Additional info: https://gixy.io/plugins/proxy_pass_normalized/
Reason: The `proxy_pass` URI is built from the decoded request path, which is sent without being escaped again, so `%3F` reaches the upstream as `?`.
Pseudo config:

server {
        server_name onlyoffice.engelen.eu;
        
        location ~ ^(\/[\d]+\.[\d]+\.[\d]+[\.|-][\w]+)?(\/(doc|downloadas)\/.*) {
                proxy_pass http://onlyoffice-docservice$2$is_args$args;
        }

        location ~* ^(\/[\d]+\.[\d]+\.[\d]+[\.|-][\w]+)?\/(info)(\/.*)$ {
                proxy_pass http://onlyoffice-docservice/$2$3;
        }

        location ~* ^(\/[\d]+\.[\d]+\.[\d]+[\.|-][\w]+)?\/(internal)(\/.*)$ {
                proxy_pass http://onlyoffice-docservice/$2$3;
        }
}
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 27.05 (Axolotl), 27.05.20261230.10b536f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/mpwwmsvmpqvrx8ziwmwg8j0bp6jcnk9l-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609384
