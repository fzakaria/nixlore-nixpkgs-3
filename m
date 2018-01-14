From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 21:39:10 +0000
Message-ID: <33675.c357544700@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357544700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a new version of the derivation for home-assistant, which you can find here: https://github.com/NixOS/nixpkgs/compare/master...dotlambda:home-assistant.
This uses `--skip-pip` and my proposed `extraBuildnputs`.
I added all dependencies listed in `setup.py` as well as those that were not found when running `hass --open-ui`. To avoid depending on `pip`, the appropriate import was removed.
I didn't make the frontend optional as @flokli proposed since `hass_frontend` is imported as soon as `hass` is run, regardless of the arguments.
The main thing that still has to be done is writing a NixOS module.

I hope you don't mind that I kept you as a maintainer, @f-breidenstein.

What do you think, @FRidh?
