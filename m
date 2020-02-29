From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 29 Feb 2020 02:55:44 +0000
Message-ID: <80075.c592831452@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-592831452
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that this segmentation fault was resulted from cache on `$HOME/.cache/go-build`, because I added the `libglvnd.dev`.
I tried to add this lib because I was not finding the `GL/glx.h` header lib but for some reason this lib leads to a segmentation fault, so I think this is not the right lib to get this GL header.
![image](https://user-images.githubusercontent.com/7820865/75599666-d346bc80-5a85-11ea-8153-f6b70b89f406.png)

Does anybody knows in which lib from nix I can find this `GL/glx.h`?
I'm feeling that I'm so close to make this work :persevere:
