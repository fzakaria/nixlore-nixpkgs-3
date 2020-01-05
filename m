From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix GLib-GIO-ERROR rg.gtk.Settings.FileChooser
Date: Sun, 05 Jan 2020 07:36:06 +0000
Message-ID: <75851.c570885938@nixpkgs.nixlore.dev>
In-Reply-To: <75851@nixpkgs.nixlore.dev>
References: <75851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75851#issuecomment-570885938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit stuck trying to prevent the double wrapping. I tried the method mentioned in the manual for Qt apps but this did not seem to apply any of prefixes specified in `gappsWrapperArgs`. I then tried this

```
  preFixup = ''
    qtWrapperArgs+=(
      ''${gappsWrapperArgs[@]}
    )
  '';
```

which did add the correct arguments to two of the binaries (`vlc` and `vlc-wrapper`), with the other binary wrappers seem to reference these two. However, when the `vlc` program is run and one tries to open a file, the `Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'` error happens. This is the original error that prompted the PR.

When using the double wrapped setup, the `gappsWrapperArgs` are wrapped on every binary (`vlc`, `rvlc`, etc), and this seems to solve the original schema issue.

I'm not quite sure where to go from here. I checked through the repository for similar cases and it seems that these two solutions are commonly used, but neither worked out.

- Add the arguments in a `preFixup` using something similar to what is above (remmina has this type of modification). As mentioned this added the prefix arguments to the wrapper scripts but the main open file issue remained.
- Add `gappsWrapperArgs` when manually calling `wrapProgram` (telegram has this approach). This option could be done but would remove the nice machinery already existing for wrapping the Qt arguments.

I also tried the following

- Adding the values to `makeWrapperArgs` directly but this did not seem to do anything.
- Adding the prefix values of `gappsWrapperArgs` explicitly to `qtWrapperArgs`, but this had the same result as the main attempt above.
