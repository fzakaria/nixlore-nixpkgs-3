From: "Karrq" <Karrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot-clj (pkgs.boot) tries to download JAR at runtime, cannot be used by builder
Date: Thu, 06 Mar 2025 09:04:54 +0000
Message-ID: <51200.c2703228099@nixpkgs.nixlore.dev>
In-Reply-To: <51200@nixpkgs.nixlore.dev>
References: <51200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51200#issuecomment-2703228099
X-GitHub-Login: Karrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @charles-dyfis-net, I was interested in packaging the tool, which you can find on my repo [here](https://github.com/Karrq/my-nix/blob/main/packages/boot.nix).
I think it's not perfect, at the very least I'd love to cache the deps so we don't need to refetch them to build the final jar each time.
I'm also not sure if the wrapper script is appropriate, but at least it works to use boot _normally_ whilst having the necessary files in the store.

Because of that, I'm not sure if you can use it in a builder directly, but I believe if you specify the `BOOT_HOME` env in your derivation to be a writeable directory it should work :)
