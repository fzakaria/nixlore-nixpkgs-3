From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Fri, 31 Aug 2018 12:51:45 +0000
Message-ID: <43680.c417654159@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417654159
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was actually with C# compilation. The last line of this example was what needed the fix, and it should be a simple testcase (note that you must pass the Gtk option on line 3 for Linux support): https://github.com/picoe/Eto/wiki/Quick-Start#dotnet-new

The Eto.Forms tests will likely trigger the bug, but I am unable to check right now. If necessary, I can, though. https://github.com/picoe/Eto/tree/master/test/Eto.Test

For a project I have worked on, but not tested with MSBuild (though logic dictates that it "should" encounter the bug), see: https://github.com/EverestAPI/HookedMethod
