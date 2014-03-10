From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: Add patch to fix TLS / TTLS certificate verification
Date: Mon, 10 Mar 2014 21:26:17 +0000
Message-ID: <1913.c37236489@nixpkgs.nixlore.dev>
In-Reply-To: <1913@nixpkgs.nixlore.dev>
References: <1913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1913#issuecomment-37236489
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can disable verification as a valid CA signed certificate but you cannot disable this check (the check against the server certificate x509 property being set) and still keep certificate validation. And as vcunat points out, this will be removed in the future. That being said, Arch is using 2.1 and has already backported this fix.
