From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/skel is not being used for createHome
Date: Wed, 16 Apr 2025 01:57:10 +0000
Message-ID: <33586.c2807986634@nixpkgs.nixlore.dev>
In-Reply-To: <33586@nixpkgs.nixlore.dev>
References: <33586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33586#issuecomment-2807986634
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of hacky, you can probably simulate /etc/skel with tmpfiles. Mind you, I haven't tried this myself but I have a bit of a tmpfiles symlink farm myself and I have done things like this to make it.
```nix
{
  systemd.user.tmpfiles.rules = [
    "C %h - - - - ${./skel}"
    # a breakdown of this could sound as follows:
    # `C` -> Create file/directory
    # `%h` -> The alias tmpfiles uses for home directories.
    # `- - - -` These handle the mode (presumably something like 0777, lucky files!), owner, group, and age (before it expires and dies.)
    # ${./skel} -> You know it already.
  ];
}
```
I won't drag on about the imperativity of /etc/skel (you heard enough of that already) but I do think there should be a way to initialise the home directory. Currently, I am kind of caught up on other things at the moment but I could look into trying something like that.
