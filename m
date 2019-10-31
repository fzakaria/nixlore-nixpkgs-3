From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl reload causes Prosody to read wrong configuration file
Date: Thu, 31 Oct 2019 13:39:33 +0000
Message-ID: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the Prosody module with [this configuration](https://github.com/majewsky/nixos-modules/blob/e983aa57de6406906290c670e0d0d8be7aff6deb/prosody.nix). When I do `systemctl restart prosody.service`, everything works as expected:

```
Okt 31 14:22:13 hostname systemd[1]: Stopped Prosody XMPP server.
Okt 31 14:22:13 hostname prosody[11963]: socket: try to close server with id: 28179a0
Okt 31 14:22:13 hostname prosody[11963]: socket: closing client with id: 28179a0 server to close
Okt 31 14:22:13 hostname prosody[11963]: general: Shutting down...
Okt 31 14:22:13 hostname systemd[1]: prosody.service: Consumed 286ms CPU time, received 24.1K IP traffic, sent 19.6K IP traffic.
Okt 31 14:22:13 hostname prosody[11963]: general: Shutdown status: Cleaning up
Okt 31 14:22:13 hostname prosody[11963]: general: Shutdown complete
Okt 31 14:22:17 hostname systemd[1]: Starting Prosody XMPP server...
Okt 31 14:22:17 hostname prosody[13882]: mod_posix: Prosody is about to detach from the console, disabling further console output
Okt 31 14:22:17 hostname prosody[13884]: mod_posix: Successfully daemonized to PID 13884
Okt 31 14:22:17 hostname prosodyctl[13881]: Started
Okt 31 14:22:17 hostname systemd[1]: Started Prosody XMPP server.
```

However, when I do `systemctl reload prosody.service` instead (as one would like to do e.g. when rolling over to a new TLS cert in `security.acme.certs.${domainName}.postRun`), it says this instead:

```
Okt 31 14:13:39 hostname systemd[1]: Reloading Prosody XMPP server.
Okt 31 14:13:39 hostname prosody[11963]: mod_posix: Received SIGHUP
Okt 31 14:13:39 hostname systemd[1]: Reloaded Prosody XMPP server.
Okt 31 14:13:39 hostname prosody[11963]: startup: Reloading configuration file
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for example.com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for example.com
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for com
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for example.com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for example.com
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for com
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for example.com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for example.com
Okt 31 14:13:39 hostname prosody[11963]: certmanager: Searching /nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs for a key and certificate for com...
Okt 31 14:13:39 hostname prosody[11963]: certmanager: No certificate/key found for com
```

I'm not entirely sure why it's trying to read from `/nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/certs` when I've set it up to read from `/var/lib/prosody/certs` in my configuration. My hypothesis is that it's reading `/nix/store/yq9k33s4n50rrfp1vxqyxxm5q9d3sjhw-prosody-0.11.2/etc/prosody/prosody.cfg.lua` instead of `/etc/prosody/prosody.cfg.lua`, because the former references the `certs` directory that Prosody is looking at.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(stefan): `""`
 - channels(root): `"nixos-19.09.976.c75de8bc12c, nixos-unstable-20.03pre198214.4cd2cb43fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- services.prosody
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72367
