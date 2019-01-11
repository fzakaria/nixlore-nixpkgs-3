From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is unable to connect to pulseaudio
Date: Fri, 11 Jan 2019 15:16:24 +0000
Message-ID: <39635.c453549679@nixpkgs.nixlore.dev>
In-Reply-To: <39635@nixpkgs.nixlore.dev>
References: <39635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39635#issuecomment-453549679
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hope you don't mind me hijacking this thread, but I put a good couple of hours into getting mopidy to work on NixOS and this thread is one of the first search results when trying to troubleshoot problems.

The above config lead to the error messages to disappear in the mopidy log. However, I could still not play any music. Mopidy's debug output also stated that it successfully connected to pulseaudio, so I really don't know where the problem was.

 Eventually I was able to solve it by simply enabling pulseaudio system-wide and leaving all the default settings from mopidy (no config needed):
```
services.mopidy.enable = true;

hardware.pulseaudio = {                                                                 
      enable = true;                                                               
      systemWide = true;                                                                                             
}; 
```

In hindsight, I should have tried this much earlier...
