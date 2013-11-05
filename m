From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Tue, 05 Nov 2013 20:48:02 +0000
Message-ID: <1119.c27810817@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27810817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- GI_TYPELIB_PATH should point to introspection data (I think you fixed that fine).
- For the schemas, I think something like this should work:

```
  postInstall = ''
    # Tell Glib/GIO about the MIME info directory, which is used
    # by `g_file_info_get_content_type ()'.
    wrapProgram "$out"/bin/* \
      --prefix XDG_DATA_DIRS : "${shared_mime_info}/share:$out/share"
  '' + gnome3.gsettings_desktop_schemas.doCompileSchemas;
```

This does work for evince, though maybe its a little too complicated and could be simplified....
