From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Sun, 25 Nov 2018 16:24:20 +0000
Message-ID: <50959.c441452776@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441452776
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sage apparently by default does not show any interactive plots. It instead expects you to write plots into a file. You can however select a different backend using `%matplotlib <backend>`.

I've just pushed #51032 to add tkinter (`%matplotlib tk`). Within the now working jupyter notebook `%matplotlib inline` works without issues. Not sure why it displayed plots on the "default ubuntu tarball", but I tried it in a sage build from source and it doesn't display anything by default.
