From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Sun, 02 Apr 2017 10:35:43 +0000
Message-ID: <24541.c290977963@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-290977963
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just more detail: I wanted to see whether the X server could be a factor but I have tested running both under TigerVNC (`vncserver`) and also with SSH forwarding X11 to an OSX Mavericks host and the problem is the same.

I also tried running the stock Pharo 5.0 image in a headless spur VM and that fails like this:

```
[luke@interlaken:~]$ pharo-spur-vm-nox Pharo-50771.image 
Array>>exception
Array(Object)>>doesNotUnderstand: #exception
Context>>runUntilErrorOrReturnFrom:
[ tmp1 runUntilErrorOrReturnFrom: arg1 ] in Process>>complete: in Block: [ tmp1 runUntilErrorOrReturnFrom: arg1 ]
BlockClosure>>ensure:
Process>>evaluate:onBehalfOf:
Process>>complete:
Process>>return:value:
[ self return: tmp1 value: tmp1 receiver ] in Process>>popTo: in Block: [ self return: tmp1 value: tmp1 receiver ]
BlockClosure>>ensure:
Process>>evaluate:onBehalfOf:
Process>>popTo:
Process>>terminate
WeakArray class>>restartFinalizationProcess
WeakArray class>>startUp:
ClassSessionHandler>>startup:
[ :arg2 | arg2 startup: arg1 ] in WorkingSession>>runStartup: in Block: [ :arg2 | arg2 startup: arg1 ]
[ arg2 value: arg3 ] in [ :arg3 | 
[ arg2 value: arg3 ]
	on: Exception
	do: [ :arg4 | self errorHandler handleError: arg4 ] ] in WorkingSession>>runList:do: in Block: [ arg2 value: arg3 ]
BlockClosure>>on:do:
[ :arg3 | 
[ arg2 value: arg3 ]
	on: Exception
	do: [ :arg4 | self errorHandler handleError: arg4 ] ] in WorkingSession>>runList:do: in Block: [ :arg3 | ...
Array(SequenceableCollection)>>do:
WorkingSession>>runList:do:
WorkingSession>>runStartup:
WorkingSession>>start:
SessionManager>>snapshot:andQuit:
SmalltalkImage>>snapshot:andQuit:
ImageCleanerCommandLineHandler>>activate
ImageCleanerCommandLineHandler class(CommandLineHandler class)>>activateWith:
[ arg1 activateWith: commandLine ] in PharoCommandLineHandler(BasicCommandLineHandler)>>activateSubCommand: in Block: [ arg1 activateWith: commandLine ]
BlockClosure>>on:do:
PharoCommandLineHandler(BasicCommandLineHandler)>>activateSubCommand:
receiver of "last" is nil
UndefinedObject(Object)>>doesNotUnderstand: #last
[ :arg1 | (tmp4 := self lastMatchValueSequence: {arg1}) notNil ] in FreeTypeNameParser>>extractSlant in Block: [ :arg1 | (tmp4 := self lastMatchValueSequence: {a...etc...
[ :arg4 | 
(arg1 value: arg4)
	ifTrue: [ ^ arg2 cull: arg4 ] ] in Array(Collection)>>detect:ifFound:ifNone: in Block: [ :arg4 | ...
Array(SequenceableCollection)>>do:
Array(Collection)>>detect:ifFound:ifNone:
Array(Collection)>>detect:ifNone:
FreeTypeNameParser>>extractSlant
FreeTypeNameParser>>parse
FreeTypeEmbeddedFileInfo(FreeTypeFileInfoAbstract)>>extractAttributesFromNames
EmbeddedFreeTypeFontInstaller>>addFromFileContents:baseName:
SourceCodeProRegular class(EmbeddedFreeTypeFontFontDescription class)>>installFontsIn:
[ :arg2 | arg2 installFontsIn: arg1 ] in EmbeddedFreeTypeFontFontDescription class>>installAllFontsIn: in Block: [ :arg2 | arg2 installFontsIn: arg1 ]
OrderedCollection>>do:
EmbeddedFreeTypeFontFontDescription class>>installAllFontsIn:
EmbeddedFreeTypeFontInstaller>>installAllFontsIn:
[ :arg1 | arg1 installAllFontsIn: self ] in FreeTypeFontProvider>>updateEmbeddedFreeTypeFonts in Block: [ :arg1 | arg1 installAllFontsIn: self ]
OrderedCollection>>do:
FreeTypeFontProvider>>updateEmbeddedFreeTypeFonts
FreeTypeSettings class>>updateFreeType
FreeTypeSettings class>>startUp:
ClassSessionHandler>>startup:
...
```
