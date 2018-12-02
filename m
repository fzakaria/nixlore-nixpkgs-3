From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Sun, 02 Dec 2018 10:26:08 +0000
Message-ID: <10025.c443496874@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-443496874
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) The new link to the accountsservice bug is [here](https://gitlab.freedesktop.org/accountsservice/accountsservice/issues/7). The dependent bug for ControlCenter is still [here](https://bugzilla.gnome.org/show_bug.cgi?id=788396)

That being said, reading only these two bugs make me think the ControlCenter maintainers (who acknowledged the issue on their side AFAIU) may be right in that we could make NixOS more user-friendly by having accountsservice actually edit the declarative configuration.

Maybe this discussion should be located somewhere else, but I think that making “simple” NixOS configurations automatically-editable may make for a better user experience. This is not impossible, emacs does something like this with `custom.el`: a turing-complete configuration, but when it's simple enough it can be edited with a graphical editor -- which would in this specific case be relayed by nixos' implementation of accountsservice.
