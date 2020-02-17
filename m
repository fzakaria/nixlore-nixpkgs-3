From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 17 Feb 2020 00:26:27 +0000
Message-ID: <79876.rc379947957@nixpkgs.nixlore.dev>
In-Reply-To: <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379947957
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A free basic image editor, similar to Microsoft Paint, but aiming at the GNOME desktop.";
> +    homepage = "https://maoschanz.github.io/drawing/";
> +    maintainers = with maintainers; [ mothsart ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

see https://github.com/maoschanz/drawing/blob/eb2397bccac38c8d671d33a66a8bcc8de5352927/src/message_dialog.py#L8
