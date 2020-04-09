From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: create certificates in subdirectory
Date: Thu, 09 Apr 2020 08:46:26 +0000
Message-ID: <84781.c611410679@nixpkgs.nixlore.dev>
In-Reply-To: <84781@nixpkgs.nixlore.dev>
References: <84781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84781#issuecomment-611410679
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Mic92 on not introducing migration code to handle migrations from the current lego folders to the new locations after this PR, especially as it's just a matter of re-requesting certificates.

I don't have a super strong opinion on ` /var/lib/acme/.lego/${cert}/` vs. ` /var/lib/acme/${cert}/.lego/` - both have its advantages and disadvantages.

I think the structure propose here is a bit better, considering there might very well be another LE client in the future that does support multiple certificates with the same common name properly.
