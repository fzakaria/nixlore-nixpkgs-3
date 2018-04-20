From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse: how to pass -javaagent
Date: Fri, 20 Apr 2018 17:10:09 +0000
Message-ID: <39015.c383161710@nixpkgs.nixlore.dev>
In-Reply-To: <39015@nixpkgs.nixlore.dev>
References: <39015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39015#issuecomment-383161710
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, I just tried it for a user whose Eclipse never has had Lombok installed. I added
```
jvmArgs = [ "-javaagent:${pkgs.lombok}/share/java/lombok.jar" ];
```
and it seems to have installed OK as shown in the About dialog box:

![2018-04-20-185909_886x496_scrot](https://user-images.githubusercontent.com/798147/39063998-1ddb5cd6-44cd-11e8-9569-7224e11f3d6c.png)

Indeed, I have since earlier added support for Lombok in the eclipse Home Manager module that uses [this exact method](https://github.com/rycee/home-manager/blob/9141d11a7d8f2293d52aa6eed840afe18b998a3e/modules/programs/eclipse.nix#L48-L49).
