From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Tue, 21 May 2019 08:51:20 +0000
Message-ID: <61746.c494301199@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-494301199
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more thoughts specifically about networking: it's somewhat of NixOS issue too. The same conflict will happen if there are two users logged in at the same time because we load networking modules in system-wide `default.pa`. Not sure how to improve this without suggesting users not to use `hardware.pulseaudio.tcp` at all and loading modules in their own configuration files instead.
