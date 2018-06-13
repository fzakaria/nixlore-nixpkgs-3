From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Wed, 13 Jun 2018 04:59:31 +0000
Message-ID: <41858.c396813754@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-396813754
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand this change is intended to mimic the functionality of `useradd --skel` but how about making it so that new files can be added after the initial creation of the home directory? 

The module could use an option similar to `environment.etc` to define the configuration at build time and then at runtime a systemd one-shot service (or an activation script) can copy any of the missing configurations to the user's home directory. In fact, the option can be used to define whether the file should be symlinked into the Nix store or copied.

      users.users.testuser = {
        isNormalUser = true;
        homeContents = {
          ".config/openbox/rc.xml" = {
            source = openboxConfig;
          };
        };
      };

This means that like with `environment.etc` other modules would be able to add content after-the-fact.
