From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Sun, 31 Jul 2022 21:11:58 +0000
Message-ID: <38628.c1200501310@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-1200501310
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have got most of a Darling build file running, but I have found an interesting issue. Wever I build I get the following error: 
```
       > CMake Error at src/CoreAudio/CoreAudio/CMakeLists.txt:20 (add_framework):
       >   Unknown CMake command "add_framework".
       >
       >
```
From this cmake file: 
```
add_framework(CoreAudio
	FAT
    CURRENT_VERSION
    VERSION "A"

    SOURCES
        ${coreaudio_sources}

    DEPENDENCIES
        system
        cxx
        CoreFoundation
        pulse
)
```
As far as I can tell, the `add_framework` command is a special MacOS thing, and I unfortunately do not understand CMake well enough to fix it...
