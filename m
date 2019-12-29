From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 29 Dec 2019 22:28:03 +0000
Message-ID: <60788.c569547573@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-569547573
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now successfully created a Mastodon instance using this module and NixOps and a configuration that looks like this:
```
  tooter = { config, pkgs, ... }: {
    services.mastodon = {
      enable = true;
      configureNginx = true;
      localDomain = "example.com";
      smtp = {
        host = "smtp.example.org";
        port = 587;
        user = "user@mail.example.com";
        fromAddress = "Administrator <admin@mail.example.com>";
      };
    };
    networking.firewall.allowedTCPPorts = [ 80 443 ];
  };
```
I deployed it, copied my SMTP password over, restarted it, used its web interface to create an account, and then needed to use `tootctl` to promote the account to an administrator.  But `tootctl` needs Mastodon's environment variables to be set up correctly, or it won't work.  My solution to that problem can be found in my [60788-tootctl branch](https://github.com/happy-river/nixpkgs/tree/60788-tootctl). It creates a shell script `mastodon-env` which sets up the environment for another command.  With that done, making an administrator account became:
```
$ nixops ssh -d mastodon tooter
[root@tooter:~]# su - mastodon -s /bin/sh
[mastodon@tooter:~]$ mastodon-env tootctl accounts modify myaccount --role admin
```
This works, but I'm open to better solutions.  One feature that might be added to `mastodon-env` is to make it optionally `cd` to the Mastodon package directory, which would be helpful if you want to use it to run any `rake` tasks.
