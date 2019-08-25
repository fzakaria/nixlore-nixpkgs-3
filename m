From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cleanup GNOME3 default applications
Date: Sun, 25 Aug 2019 17:47:27 +0000
Message-ID: <67310.c524649585@nixpkgs.nixlore.dev>
In-Reply-To: <67310@nixpkgs.nixlore.dev>
References: <67310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67310#issuecomment-524649585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it more, the main benefit of profiles is that they would not need `enable` options. But if we want parts of the profiles to be disableable, we would need to have options for them anyway. Also with options, we get generated documentation for free. I am not sure that is a way to go an more.

As for the subdivision, maybe it would make more sense to look on it from users’ perspective:

* Hard-core hacker wants a bare-bones GNOME Shell with minimum necessary services, not even file manager or terminal emulator – they already have favourite ones.
* Casual user might have some favourite apps but they are generally happy to use whatever comes with the desktop environment. Here we would ship the core apps.
* An organization such as a library might want a full desktop environment for their shared workstations, with programs for all possible purposes. But they probably have a sysadmin who wants to have a fine control over what gets installed on the workstations. For that reason, creating a profile that bundles all the world apps probably does not make sense.
* Non-GNOME users who want to use GNOME apps probably do not want to use all GNOME apps either, so a core collection might not make sense for them.
* A parent wants to install various games on the children’s computer. This is kind of similar to the organization but here the collection is more useful.

…
