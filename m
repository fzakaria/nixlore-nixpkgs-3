From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:49:41 +0000
Message-ID: <83551.c606330354@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606330354
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I was reading the [ECMA doc](http://www.ecma-international.org/publications/files/ECMA-ST/Ecma-119.pdf) wrong. The _Volume Identifier_ described in 8.4.6 is only relevant for _Primary Volume Descriptor_. Joliet’s _Enhanced Volume Descriptor_ has its _Volume Identifier_ described in section 8.5.5, which specifies it as `d1-characters`:

> #### 7.4.2 c-characters
> The characters of the coded graphic character sets identified by the escape sequences in a Supplementary Volume Descriptor are referred to as c-characters.
> ##### 7.4.2.1 a1-characters
> A subset of the c-characters will be referred to as a1-characters. This subset shall be subject to agreement between the originator and the recipient of the volume.
> ##### 7.4.2.2 d1-characters
> A subset of the a1-characters will be referred to as d1-characters. This subset shall be subject to agreement between the originator and the recipient of the volume.

So if I am reading it right, we are indeed not limited by character range in Joliet format, only by the 32 byte size of the field.
