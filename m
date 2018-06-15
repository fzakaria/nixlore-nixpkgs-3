From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Fri, 15 Jun 2018 20:15:30 +0000
Message-ID: <40706.c397730473@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-397730473
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem is not specific to the ```Qt5Gui_QICNSPlugin.cmake``` file. It is the first one to fail but others also fail. As I said, the problem is that when generating the files, the ```CMAKE_PLUGIN_DIR``` variable contains the installation of qtbase, while it should be that of qt-full.
