From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 12:07:27 +0000
Message-ID: <7370.c92784329@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-92784329
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I pretty much documented all my attempts at using systemd on the other ticket and failed. If someone can get it working, that'd be nice, but @rbvermaa also said it felt wrong to have a systemd service doing this and said he preferred the current way.

About the format, I'm not super-opposed to that, but it feels like a historical accident would be making this less usable. Now I can't just go to the console and look at my NixOS configuration because it's base64-encoded because NixOps (which I don't even use) can't deal with it otherwise? It just seems like such a pity that we have this super-nice configuration format (nix itself) and are dropping it in favor of a hard-to-use simple key-value mapping that forces us to preprocess the input and not be able to read it later. This feels like a "let's rip off the bandaid and deal with a little bit of transition pain" kind of situation to me. For example, the configuration I included in the original ticket would not be human-readable right now if I followed that scheme.

If you insist on the NixOps format, how should I represent the channels?
