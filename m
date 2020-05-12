From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JabRef 5
Date: Tue, 12 May 2020 12:51:01 +0000
Message-ID: <86331.c627322402@nixpkgs.nixlore.dev>
In-Reply-To: <86331@nixpkgs.nixlore.dev>
References: <86331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86331#issuecomment-627322402
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building tag v5.0 with Java14 fails due to this issue: https://github.com/gradle/gradle/issues/10248
(I did not yet try to bump Groovy to 2.5.9 on this tag.)

Building `jabref/master` with OpenJDK14 also fails with
```
> ./gradlew jlink
[...]
Error: Modules javafx.graphics and org.jabref.merged.module export package javafx.scene.layout to module org.jabref
```
