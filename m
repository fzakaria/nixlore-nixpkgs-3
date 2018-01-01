From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue when setting primary display with xrandrHeads
Date: Mon, 01 Jan 2018 22:24:19 +0000
Message-ID: <30796.c354681391@nixpkgs.nixlore.dev>
In-Reply-To: <30796@nixpkgs.nixlore.dev>
References: <30796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30796#issuecomment-354681391
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue; in my case two screens were being loaded in the wrong order. After taking a look at the system journal, it seemed that X was ignoring the configured screens, as I got the log message

```
No monitor specified for screen "Screen-nvidia[0]".
   Using a default monitor configuration.
```

I managed to get a workaround by adding the following to my `configuration.nix`:

```
{
  # ...
  services.xserver.screenSection = "Monitor \"multihead3\"";
  # ...
}
```

It seems the issue is that the multihead configuration is being correctly defined, but not correctly referenced within the Xorg config file.
