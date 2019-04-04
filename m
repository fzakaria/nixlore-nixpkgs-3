From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Thu, 04 Apr 2019 14:46:53 +0000
Message-ID: <58913.c479928100@nixpkgs.nixlore.dev>
In-Reply-To: <58913@nixpkgs.nixlore.dev>
References: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913#issuecomment-479928100
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could actually be that it's not related to nix-shell nor nix-build but PAM login. I can see these errors in the logs:

```
Apr 04 17:32:46 leevi python3.7[23965]: pam_unix(login:session): session opened for user jluttine by (uid=0)
Apr 04 17:32:46 leevi python3.7[23965]: pam_loginuid(login:session): Error writing /proc/self/loginuid: Operation not permitted
Apr 04 17:32:46 leevi python3.7[23965]: pam_loginuid(login:session): set_loginuid failed
Apr 04 17:32:46 leevi jupyterhub[23965]: [W 2019-04-04 17:32:46.341 JupyterHub auth:642] Failed to open PAM session for jluttine: [PAM Error 14] Cannot make/remove an entry for the specified session
Apr 04 17:32:46 leevi jupyterhub[23965]: [W 2019-04-04 17:32:46.341 JupyterHub auth:643] Disabling PAM sessions from now on.
```

Perhaps fixing these could solve the original issue. No idea though what's this PAM issue and how to solve it.. :thinking:
