From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Sat, 01 Aug 2015 11:17:18 +0000
Message-ID: <9020.c126903522@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126903522
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a plugin that does not work with this PR, it's called GNU ARM Eclipse (http://gnuarmeclipse.livius.net/blog/). A plugin zip file can be downloaded from sourceforge[1] -- this is the file I use. I'm not sure if this plugin is packaged in some weird way, or if simply this PR's way of handling plugins does not work for all.

Now, to the problem. When creating a new project with the GNU ARM Eclipse plugin[2], the project creation wizard fails at the end when trying to copy a template file:

```
Condition 7--> Process 1 (ilg.gnuarmeclipse.templates.core.ConditionalAddFiles)-->Error: Add Files failure: template source not found: file:/nix/store/6fir1p91y0nk6svpghyb6yzjyia2klvb-eclipse-cpp-4.4/eclipse/../../6d35mpm7a7kv1g00nz8hpi8533gaf9ya-eclipse-gnuarmeclipse-2.8.1-201504061754/eclipse/dropins/gnuarmeclipse-2.8.1-201504061754/plugins/ilg.gnuarmeclipse.templates.core_2.4.1.201504061754.jar!/templates/common//src/main/main-100-include.c
```

The .jar file in the error message exists, and within it there is also this /templates/common/src/main/main-100-include.c file that is also referred to (I'm guessing the double-slash in the error message is ignored). So as far as I can see, it should have been working. But it is not.

I compared the plugin directory created with buildEclipseUpdateSite and the official way (Eclipse -> Help -> Install New Software... -> Add... -> Archive...). With buildEclipseUpdateSite I get directories only in features/ and .jar files only in plugins/. But when installed the official way, the plugin (or eclipse) even has converted some (but not all) of the plugins/NAME.jar files into plugins/NAME/ directories. In particular for this plugin, it has extracted the *.templates.core_*.jar file that the error message refers to. Installing the plugin the official way works fine, the template file is found.

Hm, what to do? Does the plugin contain info about whether some .jar files should be extracted?

I think I remember seeing somewhere that eclipse can be invoked with some arguments to install a plugin, basically the programmatic way to do "Eclipse -> Help -> Install New Software... -> Add... -> Archive...". Or am I dreaming?

[1] http://cznic.dl.sourceforge.net/project/gnuarmeclipse/Current%20Releases/2.x/ilg.gnuarmeclipse.repository-2.8.1-201504061754.zip
[2] Create new "C Project", select any of the "STM32..." alternatives and press enter a couple of times (accept defaults) to complete the wizard.
