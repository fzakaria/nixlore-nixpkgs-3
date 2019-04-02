From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cracklib "error loading dictionary"
Date: Tue, 02 Apr 2019 20:28:38 +0000
Message-ID: <56179.c479186588@nixpkgs.nixlore.dev>
In-Reply-To: <56179@nixpkgs.nixlore.dev>
References: <56179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56179#issuecomment-479186588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps no-one used `pam_cracklib`. I am not sure how libpwquality since it uses the cracklib dictionary [by default](https://github.com/libpwquality/libpwquality/blob/7c142370ea6fc6467bfae25fc7ff8fa12105591d/src/pwqprivate.h#L45) and [propagates the error](https://github.com/libpwquality/libpwquality/blob/a29312f21c2012c2bb0a67dd5558ad713b0fe12f/src/check.c#L680-L687).
