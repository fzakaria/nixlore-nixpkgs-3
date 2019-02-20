From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "src" does not accept option path variables as a parameter
Date: Wed, 20 Feb 2019 17:53:08 +0000
Message-ID: <56023.c465685873@nixpkgs.nixlore.dev>
In-Reply-To: <56023@nixpkgs.nixlore.dev>
References: <56023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56023#issuecomment-465685873
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix behaves differently depending on whether `src` is a string (it will convert to path and copy to store) or a path (it will set `$src` to that external path, no importing). See this slightly dated but much more detailed and correct answer: https://stackoverflow.com/questions/43850371/when-does-a-nix-path-type-make-it-into-the-nix-store-and-when-not.

Maybe this here is related to what you are trying to achieve: https://github.com/NixOS/nix/issues/1528 ?

If you can provide a hash to your source, `requireFile` may be of help.
