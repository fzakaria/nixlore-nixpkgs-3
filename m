From: "lebel" <lebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: use proper path for udev/rules.d
Date: Wed, 15 Nov 2017 17:28:53 +0000
Message-ID: <31705.c344666959@nixpkgs.nixlore.dev>
In-Reply-To: <31705@nixpkgs.nixlore.dev>
References: <31705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31705#issuecomment-344666959
X-GitHub-Login: lebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does work with other Linux distros that uses the same rules file.

I get the following when I try to adb shell:

```` 
[12:27] lebeld@tardis:~
➤ adb kill-server 

[12:27] lebeld@tardis:~
➤ adb shell  
* daemon not running. starting it now at tcp:5037 *
* daemon started successfully *
error: insufficient permissions for device.
See [http://developer.android.com/tools/device.html] for more information.

[12:27] lebeld@tardis:~
➤       
````               

**NEVERMIND**

I made sure to select Transfer files in the telephone menu, which transformed my phone from a fastboot device to a OnePlus 5 phone and after that I was able to adb shell into it as a user.
