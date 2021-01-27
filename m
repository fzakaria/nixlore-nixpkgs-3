From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Wed, 27 Jan 2021 12:54:01 +0000
Message-ID: <35464.c768265701@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-768265701
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following this discussion is very difficult because there actually three or more different issues:

1. @bburdette issue: a gpg-agent **must** be installed and running to use gpg2. Solution: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-708968597

2. @srid issue: the gpg-agent socket is missing, possibly it was deleted. Check to confirm the issue: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734811503

3. @cirno-999 issue: unknown cause, stopped investigating.

Please close this issue and stop writing here. If you want help, open a new issue in which you describe in detail your setup:

1. What's your NixOS configuration? Example:
    ```
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
      pinentryFlavor = "curses";
    };
    ```
2. What's in your `gpg-agent.conf`? Example:
    ```
   enable-ssh-support
   disable-scdaemon
   default-cache-ttl 21600
   default-cache-ttl-ssh 21600
   max-cache-ttl 21600
   max-cache-ttl-ssh 21600
    ```
3. Are you using the systemd user service (with or without socket activation)? Provide the output of `systemctl --user status gpg-agent` if so.

4. Do the gpg sockets files exist? Check with `ls /run/user/$(id -u)/gnupg`

otherwise it's impossible to help you and probably make matters more confusing for other users.
