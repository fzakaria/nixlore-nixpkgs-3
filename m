From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Thu, 26 Jul 2018 01:14:55 +0000
Message-ID: <42799.c407944788@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-407944788
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, even if I try to use `gradle` alone, when I hit `Tab` (auto-complete) on the shell (`GNU bash, version 4.4.23(1)-release`), it does auto-complete what I have in the directory, which is fine, but I guess at some point the `gradle-completion` script(s) should take over the "normal" shell auto-completion.

```shell
[gorre@uplink kotlin-grpc]$ ll
total 84K
drwxr-xr-x 9 gorre 4.0K Jul 24 08:47 .git/
drwxr-xr-x 3 gorre 4.0K Jul 22 11:34 client/
drwxr-xr-x 3 gorre 4.0K Jul 22 11:32 gradle/
drwxr-xr-x 3 gorre 4.0K Jul 22 11:34 protobuf/
drwxr-xr-x 3 gorre 4.0K Jul 22 11:34 server/
-rw-r--r-- 1 gorre   91 Jun  8 21:55 .dockerignore
-rw-r--r-- 1 gorre  334 Oct 25  2017 .editorconfig
-rw-r--r-- 1 gorre  125 Jul  5 20:26 .gitattributes
-rw-r--r-- 1 gorre   83 Jul 22 11:35 .gitignore
-rw-r--r-- 1 gorre  242 Jun 19 22:01 .gitlab-ci.yml
-rw-r--r-- 1 gorre   11 Jun 14 21:33 .tool-versions
-rw-r--r-- 1 gorre 1.9K Jul  5 22:13 Dockerfile
-rw-r--r-- 1 gorre 1.1K Jul 22 11:33 LICENSE
-rw-r--r-- 1 gorre 1.5K Jul  4 16:33 README.asciidoc
-rw-r--r-- 1 gorre 2.7K Jun 14 22:12 build.gradle
-rw-r--r-- 1 gorre  157 Jun 30 20:10 docker-compose.yml
-rw-r--r-- 1 gorre   31 Oct 25  2017 gradle.properties
-rwxr-xr-x 1 gorre 5.2K Jul 22 11:32 gradlew*
-rw-r--r-- 1 gorre 2.3K Jul 22 11:32 gradlew.bat
-rw-r--r-- 1 gorre  319 Jul  5 23:00 settings.gradle
[gorre@uplink kotlin-grpc]$ gradle 
build.gradle        Dockerfile          .git/               .gitlab-ci.yml      gradlew             protobuf/           settings.gradle     
client/             .dockerignore       .gitattributes      gradle/             gradlew.bat         README.asciidoc     .tool-versions      
docker-compose.yml  .editorconfig       .gitignore          gradle.properties   LICENSE             server/

[gorre@uplink kotlin-grpc]$ ./gradlew 
build.gradle        Dockerfile          .git/               .gitlab-ci.yml      gradlew             protobuf/           settings.gradle     
client/             .dockerignore       .gitattributes      gradle/             gradlew.bat         README.asciidoc     .tool-versions      
docker-compose.yml  .editorconfig       .gitignore          gradle.properties   LICENSE             server/
```
