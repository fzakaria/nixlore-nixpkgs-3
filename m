From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: fix the two windows issue with qt5
Date: Tue, 12 Apr 2016 10:31:48 +0000
Message-ID: <14615.c208838418@nixpkgs.nixlore.dev>
In-Reply-To: <14615@nixpkgs.nixlore.dev>
References: <14615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14615#issuecomment-208838418
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this commit breaks the evaluation of the other versions.  We should probably supply `? null` to the argument and test its validity when using it.
