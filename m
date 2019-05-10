From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tomcat module doesn't expose configuration of server-wide components such as Engine or Connector
Date: Fri, 10 May 2019 06:08:58 +0000
Message-ID: <61225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61225
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tomcat module's ability to configure Tomcat's main configuration file `server.xml` is mostly limited to inserting `<Host>` elements inside the `<Engine>` element, according to the `services.tomcat.virtualHosts` configuration option. (There is also a possibility to provide the entire `server.xml` contents verbatim, but it's a non-structured, error-prone, last-resort solution that I would try hard to avoid, and I will pretend it doesn't exist here.)

This means that Tomcat components that are not under `<Host>`, such as `<Engine>` and `<Connector>`, can't be configured. Specifically, I need to override the `maxParameterCount` attribute of `<Connector>`, but I can't do this.

## Possible solution

For my specific purposes, I would like to have a structured way to configure the default HTTP connector, for example, like this:
```
services.tomcat.httpConnector.attribytes = {
  maxParameterCount = 1000000;
};
```
Although I don't need it now, this notation is flexible enough to be extended to allow representation of configuration of other `<Connector>`s:
```
services.tomcat.ajpConnector.enable = false; # enabled by default
services.tomcat.httpsConnector.enable = true; # disabled by default
services.tomcat.httpsConnector.attributes = {
  keystoreFile = "conf/tomcat.keystore";
  # other SSL-related parameters
};
services.tomcat.extraConnectors = [ {
  attributes = { port = 8081; };
} ];
```
Other, simpler solutions are possible, for example, allowing specifying XSLT transformation to apply to `server.xml`. XSLT is a pain to deal with, but it's a natural tool to employ if we just want to allow customization of the XML file without giving it too much thought.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e, nixos-unstable-19.09pre171786.34aa254f9eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61225
