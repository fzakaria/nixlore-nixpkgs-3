From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file on MacOS
Date: Thu, 23 Mar 2017 13:39:36 +0000
Message-ID: <24211.c288721936@nixpkgs.nixlore.dev>
In-Reply-To: <24211@nixpkgs.nixlore.dev>
References: <24211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24211#issuecomment-288721936
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer hi, yeah i see it when my app build like this:

```
Linking dist/build/frontend/frontend ...
Creating application bundle directory dist/build/frontend.app
Copying executable frontend into place from dist/build/frontend/frontend to dist/build/frontend.app/Contents/MacOS/frontend
Copying macos/Info.plist to dist/build/frontend.app/Contents/Info.plist
Running: /Applications/XCode.app/Contents/Developer/Tools/Rez Carbon.r -o dist/build/frontend.app/Contents/MacOS/frontend
Running: /Applications/XCode.app/Contents/Developer/Tools/SetFile -a C dist/build/frontend.app/Contents
```

After i manage to build it. However, there is no dist/build/frontend, so i recreated it once again, but still I cannot run and got the following report:

```
Application Specific Information:
abort() called
terminating with uncaught exception of type NSException
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: '+[NSUndoManager(NSInternal) _endTopLevelGroupings] is only safe to invoke on the main thread.'

```

So do I need to create the frontend.app manually every time I finish my compilation ?
