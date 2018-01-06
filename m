From: "scdbackup" <scdbackup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bashburn write problem
Date: Sat, 06 Jan 2018 08:38:23 +0000
Message-ID: <33464.c355732844@nixpkgs.nixlore.dev>
In-Reply-To: <33464@nixpkgs.nixlore.dev>
References: <33464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33464#issuecomment-355732844
X-GitHub-Login: scdbackup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

man xorriso says:
"Note that xorriso does not write audio CDs [...]"

man xorrecord (which describies xorriso -as cdrecord):
"xorrecord produces a single session with a single data track which 
 consists  of  blocks  with  2048 bytes  each."

If you want to burn CD audio tracks and/or multiple tracks per session 
by a libburn based command line tool, use cdrskin.
(Of course, wodim and cdrecord are good choices for CD media. With DVD
and BD i'd strongly recommend to use growisofs or a libburn based program.)

Have a nice day :)

Thomas
