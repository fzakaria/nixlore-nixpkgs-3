From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Sat, 10 Sep 2016 11:44:52 +0000
Message-ID: <18454.c246107427@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-246107427
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure this due to bower2nix. Fetch-bower is calling git and should handle the error's accordingly, no?

By `bower2nix`, I also mean `fetch-bower`. I have rolled the two programs into one repo.

You are definitely right, `fetch-bower` is calling `git` (indirectly, through the [bower](https://www.npmjs.com/package/bower) API), and should handle the error.

> It consistently fails for me both on the latest unstable and 16.09 channels. Can you try updating your channels?

I'm an avid subscriber to 16.09 and especially nixos-unstable, so have tested on those.

Obviously it would be easier to fix the error handling if I can make `fetch-bower/git` fail myself. Do you have any further info about your setup which might be relevant? E.g. any proxy settings required for git to work. Can I also confirm that you are running `nix-store --delete /nix/store/jfhkyajsjmbjdrc7wyrikx8ayr94ald7-jquery-3.1.0` before retrying `nix-build`?
