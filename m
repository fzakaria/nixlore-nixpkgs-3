From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse: how to pass -javaagent
Date: Mon, 16 Apr 2018 21:01:52 +0000
Message-ID: <39015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39015
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
To add support for the [lombok](https://projectlombok.org/) service in Eclipse, I would like to be able to pass `-javaagent:lombok.jar` to the Eclipse ini file.

I don't believe this is possible with the provided `eclipses.eclipseWithPlugins` function.

I have been trying the following but it is obviously wrong:
```
    (eclipses.eclipseWithPlugins {
       eclipse = eclipses.eclipse-sdk-47;
       jvmArgs = [ "-javaagent:${pkgs.lombok.out}/share/java/lombok.jar" ];
       plugins = with eclipses.plugins; [ jdt yedit testng ];
    })
```
Thanks for your help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39015
