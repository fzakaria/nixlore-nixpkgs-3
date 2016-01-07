From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipseWithPlugins: lazier evaluation
Date: Thu, 07 Jan 2016 20:05:35 +0000
Message-ID: <12189.c169791037@nixpkgs.nixlore.dev>
In-Reply-To: <12189@nixpkgs.nixlore.dev>
References: <12189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12189#issuecomment-169791037
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, it depends on what you mean by "change eclipse configuration from within the GUI". If you mean just standard configuration using the preference dialog box then that works just fine. Those settings are saved primarily within your workspace directoy (typically in a hidden directory called `.metadata`) and to a lesser extent within your `~/.eclipse` directory.

The eclipse.ini file is at a much lower level than the typical Eclipse preferences and typically tie in to things like the OSGI container that Eclipse is running inside. As a typical user you'd usually not need to mess around too much with this file. One exception being if you want to provide any command line arguments to the Java virtual machine. For that you can use the `jvmArgs` option in the `eclipseWithPlugins` function (for example I have `jvmArgs = [ "-Xmx1024m" ];` in my configuration).

If you really really need to change the eclipse.ini then I think you can use a custom one by providing the `--launcher.ini` command line argument to the `eclipse` command, for example, `eclipse --launcher.ini ~/myeclipse.ini`.
