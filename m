From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot enable IPv6 for docker by configuration
Date: Mon, 09 Sep 2019 09:33:10 +0000
Message-ID: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default docker does not enable IPv6 for containers. To enable IPv6 in containers, one has to modify `/etc/docker/daemon.json` by adding at least `{ "ipv6":true }` to it.

See https://docs.docker.com/v17.09/engine/userguide/networking/default_network/ipv6/

Due to what I found, there is no way to generate `daemon.json` with any of the NixOS configuration options `virtualisation.docker.*`. Sure I am able to generate `/etc/docker/daemon.json` manually and it also works afterwards. But somehow it feels wrong to do so. Actually the point of NixOS seems to be, that I have a central place where I can configure my system declarative. Having additional configuration files I place manually causes the system to have a non-reproducible configuration.

Therefore I think there should be additional options to enable IPv6 and also to configure `fixed-cidr-v6` in the same file.

Actually I do know, that his is not really a bug, but a feature request. But I opened it as a bug, because I found no other way to submit feature requests.

If this could be considered for inclusion, I may also submit a PR, if this is wanted by the maintainers.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.21, NixOS, 19.03.173408.bd6ba87381e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173408.bd6ba87381e"`
 - channels(matthias): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Maintainer information:**

```yaml
attribute:
  - docker
module:
  - virtualization.docker
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68349
