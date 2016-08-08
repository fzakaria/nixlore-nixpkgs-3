From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: byzanz fails to record video
Date: Mon, 08 Aug 2016 17:27:39 +0000
Message-ID: <17599.c238309255@nixpkgs.nixlore.dev>
In-Reply-To: <17599@nixpkgs.nixlore.dev>
References: <17599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17599#issuecomment-238309255
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current workaround is to create a gif and convert it to webm with ffmpeg:

```
byzanz-record out.gif
ffmpeg -i out.gif -c:v libvpx -crf 12 -b:v 500K out.webm
```
