From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx is restarted instead of reloaded on configuration changes
Date: Wed, 01 Jun 2016 19:54:44 +0000
Message-ID: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Nginx configuration changes and `nixos-rebuild switch` is executed, Nginx is restarted using stop and start separately. Not only will HTTP/HTTPS not function during that time (minor issue), but if the Nginx configuration is incorrect Nginx fails to start. Note that an incorrect Nginx configuration includes missing a file that is referenced from the configuration.

On other distributions Nginx is reloaded. It'll show an error when it cannot load the new configuration, but continues to work with the old configuration. It would be nice if that was possible in NixOS as well.

Alternatively, Nginx configuration can be checked using `nginx -t`. If that was executed before the actual switch/restart is made, that would already be a great help.

This is also important when huge configuration changes are done from NixOS, like #15862. It could break existing configurations and testing the configuration would prevent actual down-time.

I'd like to give this a shot, but I'm not sure where to start. Activation scripts? Systemd service file?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15906
