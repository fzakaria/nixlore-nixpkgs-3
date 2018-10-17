From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Wed, 17 Oct 2018 06:32:52 +0000
Message-ID: <44102.c430506513@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-430506513
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm not sure I like the idea of not using a wrapper. It's a lot more versatile than using `.nix-profile`, allowing:
- testing different plugin sets with `nix-shell` or `nix run` without having to mutate your profile
- installing it in the system profile without having to extend the patch to support multiple search paths (though that is admittedly a limitation which would be nice to remove)
- creating a systemd user service which runs it in tmux without installing it in the profile
- using profiles other than `~/.nix-profile`

Conceptually, it makes the dependencies between weechat and its plugins explicit, and minimising implicit dependencies is one of the things I like so much about nix.
