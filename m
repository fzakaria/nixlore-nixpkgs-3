From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Mon, 15 Oct 2018 13:00:48 +0000
Message-ID: <47921.c429843926@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-429843926
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I thought at first, @kuznero, but the file is in fact still there:

```
$ curl -O -L https://github.com/ryanoasis/nerd-fonts/archive/2.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    104      0 --:--:--  0:00:01 --:--:--   104
100 14.1M    0 14.1M    0     0  1558k      0 --:--:--  0:00:09 --:--:-- 2823k [I stopped the download]
```

Try the above with the verbose (-v) flag and see if it gives you some insight. It should redirect to `https://codeload.github.com/ryanoasis/nerd-fonts/tar.gz/2.0.0` and perform the download from there.
