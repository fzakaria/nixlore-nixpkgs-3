From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running tests with buildRustCrate
Date: Tue, 28 Jan 2020 22:41:28 +0000
Message-ID: <59177.c579500155@nixpkgs.nixlore.dev>
In-Reply-To: <59177@nixpkgs.nixlore.dev>
References: <59177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59177#issuecomment-579500155
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I just found out about crate2nix. What was wrong with carnix? How does crate2nix fix it? Are you interested in merging the projects?

While we probably shouldn't have the conversation here but on either of the issue trackers. I'll try to summarize the benefits from my personal perspective (not offensive towards carnix):

* The code generation is a lot saner. It is using an actual templating language to generate the files and not some complex code that generates Nix expressions where you have to take care of manually escaping strings
* The code uses `cargo metadata` to derive what needs to be done. I do not remember what carnix did but I can now just use `cargo metadata | jq .` and look at the metadata that is used to build the Nix file.
* It had tests that I could easily extend whenever I added something
* @kolloch is super responsive to feedback on the issue tracker and generally very nice to work with <3
* lastly it was much more approachable to contributions and it had a some documentation on the README.md.
