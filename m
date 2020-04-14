From: "wil3" <wil3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Tue, 14 Apr 2020 20:26:59 +0000
Message-ID: <58273.c613663791@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-613663791
X-GitHub-Login: wil3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same problem. I was finally able to isolate the issue. It occurs for me if the directory contains a gif. 

To reproduce,
* Download gif to directory, e.g. [fast parrot](https://emojis.slackmojis.com/emojis/images/1471119456/981/fast_parrot.gif?1471119456)
* Click paper clip -> Add file from your computer
* Navigate to directories without gif --> ok
* Navigate to directory with gif --> slack crashes

I have slack for ubuntu 18.04 e0514fa-s@1586890343
