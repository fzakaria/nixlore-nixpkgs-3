From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autossh: systemd service doesn't get ssh agent socket path
Date: Sun, 21 Aug 2016 18:47:51 +0000
Message-ID: <17901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17901
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I found it a bit puzzling how to get autossh to actually work instead of failing with authentication errors, until I realized that the systemd service just doesn't have the SSH_AUTH_SOCK variable set at all.

Once I knew that, I could do
```
systemd.services.autossh-<MY-SESSION-NAME>.environment = {
  SSH_AUTH_SOCK = "/run/user/1000/ssh-agent";
};
```
but that's a bit clunky to do for each session, and it's very non-obvious for someone who just wants to get an autossh tunnel up and running.

Is there a nice way to do this? I'd like to add an option to the autossh service, but it's unclear to me how I would generate the appropriate socket path value for the given user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17901
