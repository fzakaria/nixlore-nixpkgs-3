From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asound.conf configurability (problem with sound on Dell XPS 13)
Date: Wed, 14 Jan 2015 08:32:19 +0000
Message-ID: <5755.c69884208@nixpkgs.nixlore.dev>
In-Reply-To: <5755@nixpkgs.nixlore.dev>
References: <5755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5755#issuecomment-69884208
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also refrain from explicitly enabling or disabling `dmix`.
Many sound cards support hardware mixing and don't need dmix. Alsa's default is to only enable dmix for cards that are not capable by themselves.
