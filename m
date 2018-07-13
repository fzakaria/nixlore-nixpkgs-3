From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: init at 0.9.7
Date: Fri, 13 Jul 2018 13:30:34 +0000
Message-ID: <43447.c404834002@nixpkgs.nixlore.dev>
In-Reply-To: <43447@nixpkgs.nixlore.dev>
References: <43447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43447#issuecomment-404834002
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Thanks a lot! I can confirm that this works for me!

I have two small comments:
1. It might make sense to make `lollypop` depend on this. Technically, it is not a required dependency but I am not sure if this is intended by upstream. At the very least a comment in the `lollypop` derivation might be useful since just not having menu items show up is somewhat confusing.
2. You seem to have added `kid3` and `easytag` to the PATH of `lollypop-portal`. I wonder if it might not be best to just have users install those packages if they want them especially given that `lollypop` supports more tag editors (see https://gitlab.gnome.org/World/lollypop/blob/master/lollypop/define.py#L24 but I think you could even configure an arbitrary editor).
