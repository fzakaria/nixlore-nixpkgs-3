From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Sat, 01 Jun 2019 07:41:07 +0000
Message-ID: <61746.c497922256@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-497922256
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Nice find! So they whitelist plugins instead of blacklisting them as I do.

Pros for my solution:
* It's a patched system configuration; the user gets what they expect (but I'm not sure it's useful in practice, are there any obscure settings that we really want to have in GDM if user set them?);

Cons for my solution:
* Plugins whack-a-mole.

Pros for their solution:
* Clean and robust;

Cons:
* Not a system configuration (but again I don't see much problem with it).

I say let's use Fedora's solution.
