From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include sound samples in Dirt output
Date: Sun, 07 Jun 2015 04:41:39 +0000
Message-ID: <8179.c109689694@nixpkgs.nixlore.dev>
In-Reply-To: <8179@nixpkgs.nixlore.dev>
References: <8179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8179#issuecomment-109689694
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now using multiple inputs. Also applied a small patch to tell it where to find the samples (is it ok for one of the outputs to reference the other like this)? Without the patch the program is looking in "./samples", so it was necessary to do some hacky 'cd-into-the-nix/store-next-to-the-binary' to run. With multiple outputs that hacky approach wouldn't work at all any more since there's no way to know where the samples are.
