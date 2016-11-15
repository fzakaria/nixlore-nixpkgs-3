From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Java packages
Date: Tue, 15 Nov 2016 20:11:46 +0000
Message-ID: <20444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I am replacing #12770 with this.

I have taken most of the concepts from the mentioned PR and cleaned them up.
I have also added a full build of JUnit 4.12 and a sample project, which uses said JUnit version.

Most artifacts are binaries because an extremely simplistic project like the one I created requires hundreds of artifacts. Building all of those from source is (surprisingly) impossible. - The Java world for you :D

I am terrible at rebasing in git, so I suggest we squash upon PR merge. (I did things out of order and in weird chunks, so it would not be a straight rebase with squashing; unless we remove context)

Here is what I have done:

**Build support**

Essentially what was already in #12770 except much less copying because as it turns out, Maven does like symbolic links if you do it right :)
I have a way to fetch Maven Central binaries (`fetchMaven`) and a build helper (`mavenbuild`).
I have also added optional `skipTests` and `quiet` parameters (both of which default to `true`).

Why default `skipTests` to `true`?
Turns out, JUnit expects `hamcrest-core` on the classpath without defining it as an explicit runtime dependency. If somebody knows how to convince a `pom.xml` that depends on JUnit but not `hamcrest-core` to run tests in offline mode, please do provide feedback.

**Plugins**

I have added a large number of default Maven plugins.
Theses are needed to get Maven to do anything at all...
I have created `mavenMinimal` for this purpose, a list of plugins and their dependencies that are required no matter what you are building. This list of automatically included when using `mavenbuild`.

**Libraries**

So far, I have all the libraries that are needed to
- Run Maven (3.3.9)
- Build JUnit 4.12
- Run tests using JUnit 4.12

**Mirror**

I have added a `maven` alias to the `fetchurl` mirrors. This is not strictly required but may help in the future if URLs change or another mirror can be added.

**Useful stuff**

- JUnit 4.12
- Maven-Hello v1.0 and v1.1 (sample project to prove things work, code on GitHub)

**Collections**

Generally, if you have one of the Maven libraries that you depend on, they eventually pull in all their brothers and sisters with the same versions numbers as well. So I created `mavenLibs` collections to make things easier.

**SHA512**

Sorry @copumpkin, I know we just talked about it but the number of SHA512 in my branch had already been in the triple digits, so I kept it this way. (Forgive me :D)

**Maven**

The Maven/Java environment is dirty, crazy and unorganized for the most part.
Try building a "Hello World" application and you need to pull in hundreds of dependencies.
Don't even think about building all of those from source (see #12770) for examples of circular dependencies and seemingly endless chains of dependencies that will feel like time travel into the beginnings of Java.
This is why the code in this PR looks the way it does and lists more than 3,500 new LoC.
Compared to the old PR I have already abstracted and massively simplified...

**Future**

I would ask for any feedback I can get here.
This has been a lot of work but if most people are against this, I won't be mad.
If we decide to include `javaPackages` into nixpkgs, we should definitely write some documentation, which is why I added the appropriate label.

Note sure what else to say...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20444
base-commit: 08779a71e996a8d2a8a1f185d04e7d833b8c7884
