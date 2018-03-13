From: "mattywillo" <mattywillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update unity3d to 2017.3.0
Date: Tue, 13 Mar 2018 07:20:49 +0000
Message-ID: <34399.c372570023@nixpkgs.nixlore.dev>
In-Reply-To: <34399@nixpkgs.nixlore.dev>
References: <34399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34399#issuecomment-372570023
X-GitHub-Login: mattywillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installation procedure for Unity3d > 2017.3.0 has changed, you now need to run a small binary they provide, which downloads the actual files.

Taking a look at the 2018.1.0b8 version, the downloader seems to fetch an [ini](http://beta.unity3d.com/download/ee2fb9f9da52/unity-2018.1.0b8-linux.ini) that contains a list of components with urls that are publicly accessible. 

Not sure what the best way to package the new versions is, as it seems like we either need to download the components individually and put them together on our end, or patch and run the installer which I'm not sure if thats compatible with nix packaging?
