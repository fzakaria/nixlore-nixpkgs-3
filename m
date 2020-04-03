From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nodePackages.clean-css` is the wrong package
Date: Fri, 03 Apr 2020 16:45:59 +0000
Message-ID: <82527.c608545398@nixpkgs.nixlore.dev>
In-Reply-To: <82527@nixpkgs.nixlore.dev>
References: <82527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82527#issuecomment-608545398
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's wrong with this? The attributes you describe correspond to the `clean-css` and `clean-css-cli` npm packages...

`clean-css` no longer contains the command line tool to run `clean-css`. It was split into the separate package `clean-css-cli`. `clean-css` just contains the library, but `nixpkgs.nodePackages` is supposed to contain command like tools (the kind of stuff you would install with `npm install -g`), not libraries.
