From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option not recognizing local changed options
Date: Mon, 09 Jun 2014 18:46:49 +0000
Message-ID: <2877.c45528272@nixpkgs.nixlore.dev>
In-Reply-To: <2877@nixpkgs.nixlore.dev>
References: <2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2877#issuecomment-45528272
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's say you add a new module with new options in your own nixpkgs clone. Then like nixos-rebuild switch -I nixpkgs=/path/to/nixpkgs it should be nixos-option -I nixpkgs=/path/to/nixpkgs, otherwise nixos-option can't find the new options.
