From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Thu, 14 Jun 2018 16:05:25 +0000
Message-ID: <41703.c397349157@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-397349157
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right. I forgot about that. So now I'm having this weird issue where inside the android-studio console, none of the normal executeables can be found. So I have to run it like 
```
/run/current-system/sw/bin/strace ~/Android/Sdk/tools/bin/avdmanager
```

But then I get the error `/usr/bin/env: ‘sh’: No such file or directory`

Which I think is just again the same issue of none of the normal executables can be found.

EDIT: Whoops. I'm being silly, I just had to add `/run/current-system/sw/bin` to `$PATH` for some reason I thought it was already there.
