From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Mon, 05 Sep 2016 04:19:29 +0000
Message-ID: <18279.c244656125@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-244656125
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone this happens to (corrupt profile + garbage-collected other profiles), you can delete your corrupt profile. First you might want to remember what was installed:

```
nix-store -q --references ~/.nix-profile
```

Then wipe the corrupted profiles out:

```
sudo rm /nix/var/nix/profiles/per-user/yourname/profile
sudo rm /nix/var/nix/profiles/per-user/yourname/profile-*-link
```

Then start again from scratch.

Thanks to clever and vcunat for helping me!
