From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: love_0_8/0_9 fails to build
Date: Fri, 06 Sep 2019 14:27:43 +0000
Message-ID: <68209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68209
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Packages for LÖVE seems not be able to build

**To Reproduce**
Steps to reproduce the behavior:
- nix-env -iA nixos.love_0_8
- nix-env -iA nixos.love_0_9

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173426.541d9cce8af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173426.541d9cce8af"`
 - channels(gurkan): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

**Output**
Here is the failing part:
```
g++ -DHAVE_CONFIG_H -I. -I..  -I. -I./modules -I./libraries -I/usr/include/AL -I/usr/include/freetype2   -I/usr/include/SDL -D_FILE_OFFSET_BITS=64   -g -O2 -c -o modules/graphics/opengl/wrap_Graphics.o modules/graphics/opengl/wrap_Graphics.cpp
g++ -DHAVE_CONFIG_H -I. -I..  -I. -I./modules -I./libraries -I/usr/include/AL -I/usr/include/freetype2   -I/usr/include/SDL -D_FILE_OFFSET_BITS=64   -g -O2 -c -o modules/graphics/opengl/wrap_Font.o modules/graphics/opengl/wrap_Font.cpp
g++ -DHAVE_CONFIG_H -I. -I..  -I. -I./modules -I./libraries -I/usr/include/AL -I/usr/include/freetype2   -I/usr/include/SDL -D_FILE_OFFSET_BITS=64   -g -O2 -c -o modules/graphics/opengl/wrap_Canvas.o modules/graphics/opengl/wrap_Canvas.cpp
g++ -DHAVE_CONFIG_H -I. -I..  -I. -I./modules -I./libraries -I/usr/include/AL -I/usr/include/freetype2   -I/usr/include/SDL -D_FILE_OFFSET_BITS=64   -g -O2 -c -o modules/graphics/opengl/VertexBuffer.o modules/graphics/opengl/VertexBuffer.cpp
modules/graphics/opengl/VertexBuffer.cpp: In member function 'virtual void* love::graphics::opengl::VBO::map()':
modules/graphics/opengl/VertexBuffer.cpp:134:3: error: 'glGetBufferSubDataARB' was not declared in this scope
   glGetBufferSubDataARB(getTarget(), 0, getSize(), mapped);
   ^~~~~~~~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:134:3: note: suggested alternative: 'glXCopyBufferSubDataNV'
   glGetBufferSubDataARB(getTarget(), 0, getSize(), mapped);
   ^~~~~~~~~~~~~~~~~~~~~
   glXCopyBufferSubDataNV
modules/graphics/opengl/VertexBuffer.cpp: In member function 'virtual void love::graphics::opengl::VBO::unmap()':
modules/graphics/opengl/VertexBuffer.cpp:141:3: error: 'glBufferSubDataARB' was not declared in this scope
   glBufferSubDataARB(getTarget(), 0, getSize(), mapped);
   ^~~~~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:141:3: note: suggested alternative: 'glXCopyBufferSubDataNV'
   glBufferSubDataARB(getTarget(), 0, getSize(), mapped);
   ^~~~~~~~~~~~~~~~~~
   glXCopyBufferSubDataNV
modules/graphics/opengl/VertexBuffer.cpp: In member function 'virtual void love::graphics::opengl::VBO::bind()':
modules/graphics/opengl/VertexBuffer.cpp:148:3: error: 'glBindBufferARB' was not declared in this scope
   glBindBufferARB(getTarget(), vbo);
   ^~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:148:3: note: suggested alternative: 'glReadBuffer'
   glBindBufferARB(getTarget(), vbo);
   ^~~~~~~~~~~~~~~
   glReadBuffer
modules/graphics/opengl/VertexBuffer.cpp: In member function 'virtual void love::graphics::opengl::VBO::unbind()':
modules/graphics/opengl/VertexBuffer.cpp:153:3: error: 'glBindBufferARB' was not declared in this scope
   glBindBufferARB(getTarget(), 0);
   ^~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:153:3: note: suggested alternative: 'glReadBuffer'
   glBindBufferARB(getTarget(), 0);
   ^~~~~~~~~~~~~~~
   glReadBuffer
modules/graphics/opengl/VertexBuffer.cpp: In member function 'virtual void love::graphics::opengl::VBO::fill(size_t, size_t, const void*)':
modules/graphics/opengl/VertexBuffer.cpp:161:4: error: 'glBufferSubDataARB' was not declared in this scope
    glBufferSubDataARB(getTarget(), offset, size, data);
    ^~~~~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:161:4: note: suggested alternative: 'glXCopyBufferSubDataNV'
    glBufferSubDataARB(getTarget(), offset, size, data);
    ^~~~~~~~~~~~~~~~~~
    glXCopyBufferSubDataNV
modules/graphics/opengl/VertexBuffer.cpp: In member function 'bool love::graphics::opengl::VBO::load(bool)':
modules/graphics/opengl/VertexBuffer.cpp:181:3: error: 'glGenBuffersARB' was not declared in this scope
   glGenBuffersARB(1, &vbo);
   ^~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:181:3: note: suggested alternative: 'glReadBuffer'
   glGenBuffersARB(1, &vbo);
   ^~~~~~~~~~~~~~~
   glReadBuffer
modules/graphics/opengl/VertexBuffer.cpp:192:3: error: 'glBufferDataARB' was not declared in this scope
   glBufferDataARB(getTarget(), getSize(), src, getUsage());
   ^~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp: In member function 'void love::graphics::opengl::VBO::unload(bool)':
modules/graphics/opengl/VertexBuffer.cpp:214:4: error: 'glGetBufferParameterivARB' was not declared in this scope
    glGetBufferParameterivARB(getTarget(), GL_BUFFER_SIZE, &size);
    ^~~~~~~~~~~~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:214:4: note: suggested alternative: 'glGetTexParameteriv'
    glGetBufferParameterivARB(getTarget(), GL_BUFFER_SIZE, &size);
    ^~~~~~~~~~~~~~~~~~~~~~~~~
    glGetTexParameteriv
modules/graphics/opengl/VertexBuffer.cpp:226:3: error: 'glDeleteBuffers' was not declared in this scope
   glDeleteBuffers(1, &vbo);
   ^~~~~~~~~~~~~~~
modules/graphics/opengl/VertexBuffer.cpp:226:3: note: suggested alternative: 'glSelectBuffer'
   glDeleteBuffers(1, &vbo);
   ^~~~~~~~~~~~~~~
   glSelectBuffer
make[3]: *** [Makefile:2189: modules/graphics/opengl/VertexBuffer.o] Error 1
make[3]: Leaving directory '/build/love-0.8.0/src'
make[2]: *** [Makefile:2220: all-recursive] Error 1
make[2]: Leaving directory '/build/love-0.8.0/src'
make[1]: *** [Makefile:303: all-recursive] Error 1
make[1]: Leaving directory '/build/love-0.8.0'
make: *** [Makefile:234: all] Error 2
builder for '/nix/store/zn6q2snjji9d248wasf0pmb0smddyg65-love-0.8.0.drv' failed with exit code 2
cannot build derivation '/nix/store/n26cxsdziyrakd39si9sq73ccn5f2i4c-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w9fxfjf1lmjz8qm15q4475086d64piyw-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w9fxfjf1lmjz8qm15q4475086d64piyw-home-manager-generation.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68209
